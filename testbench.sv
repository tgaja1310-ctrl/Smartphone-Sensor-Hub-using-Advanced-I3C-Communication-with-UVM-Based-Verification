module tb;

reg clk;
reg reset;
reg start;
reg [7:0] sensor_data;

wire sda;
wire scl;
wire ack;

design dut(
    .clk(clk),
    .reset(reset),
    .start(start),
    .sensor_data(sensor_data),
    .sda(sda),
    .scl(scl),
    .ack(ack)
);

always #5 clk = ~clk;

initial
begin
    $dumpfile("wave.vcd");
    $dumpvars(0,tb);

    clk = 0;
    reset = 1;
    start = 0;
    sensor_data = 8'hA5;

    #20;
    reset = 0;

    #10;
    start = 1;

    #10;
    start = 0;

    #200;

    $finish;
end

initial
begin
    $monitor("TIME=%0t RESET=%b START=%b SDA=%b SCL=%b ACK=%b DATA=%h",
              $time, reset, start, sda, scl, ack, sensor_data);
end

endmodule