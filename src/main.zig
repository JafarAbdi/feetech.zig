pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    const allocator = gpa.allocator();
    defer _ = gpa.deinit();

    var serial_port = try std.fs.cwd().openFile("/dev/ttyACM0", .{ .mode = .read_write });
    defer serial_port.close();

    try serial.configureSerialPort(serial_port, .{
        .baud_rate = 1_000_000,
    });

    const id = 1;

    while (true) {
        try writeBuffer(serial_port.writer(), id, sms_sts.PRESENT_POSITION_L, &.{2}, @intFromEnum(Instruction.Read), allocator);
        const head = try serial_port.reader().readBoundedBytes(2);
        if (head.get(0) != 0xFF or head.get(1) != 0xFF) {
            std.debug.print("Invalid head bytes: {any}\n", .{head});
            return error.InvalidHeadBytes;
        }
        const b = try serial_port.reader().readBoundedBytes(3);
        const output = try serial_port.reader().readBoundedBytes(2);
        const checksum = try serial_port.reader().readByte();
        const calculated_checksum = ~(sumBytes(b.slice()) + sumBytes(output.slice()));
        if (checksum != calculated_checksum) {
            return error.ChecksumMismatch;
        }
        std.debug.print("Received byte: {any}\n", .{output});
    }
}

pub fn writeBuffer(
    writer: anytype,
    id: u8,
    memory_address: u8,
    parameters: []const u8,
    instruction: u8,
    allocator: std.mem.Allocator,
) !void {
    const N = parameters.len;
    var write_buf = try allocator.alloc(u8, 7 + N);
    defer allocator.free(write_buf);

    write_buf[0] = 0xFF;
    write_buf[1] = 0xFF;
    write_buf[2] = id;
    write_buf[3] = @intCast(3 + N); // Message length
    write_buf[4] = instruction;
    write_buf[5] = memory_address;

    for (parameters, 0..) |param, i| {
        write_buf[6 + i] = param;
    }

    write_buf[6 + N] = ~sumBytes(write_buf[2 .. 6 + N]);
    // std.debug.print("Write buffer: {any}\n", .{write_buf});
    try writer.writeAll(write_buf);
}

fn sumBytes(data: []const u8) u8 {
    var sum: u8 = 0;
    for (data) |byte| {
        sum += byte;
    }
    return sum;
}

const Instruction = enum(u8) {
    Ping = 0x01,
    Read = 0x02,
    Write = 0x03,
    RegWrite = 0x04,
    RegAction = 0x05,
    SyncRead = 0x82,
    SyncWrite = 0x83,
    Recovery = 0x06, // RESET
};

const ModelSeries = enum {
    SMCL,
    SMBL,
    STS,
    SCS,
};

const std = @import("std");
const lib = @import("feetech_zig");
const serial = @import("serial");
const sms_sts = @import("sms_sts.zig");
