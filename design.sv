module design(
    input clk,
    input reset,
    input start,
    input [7:0] sensor_data,
    output reg sda,
    output reg scl,
    output reg ack
);

reg [7:0] data_reg;
reg [2:0] count;
reg sending;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        sda = 1;
        scl = 1;
        ack = 0;
        count = 0;
        sending = 0;
    end
    else
    begin

        if(start)
        begin
            data_reg = sensor_data;
            sending = 1;
            count = 0;
            sda = 0;
        end

        else if(sending)
        begin
            scl = ~scl;
            sda = data_reg[7];
            data_reg = data_reg << 1;
            count = count + 1;

            if(count == 7)
            begin
                ack = 1;
                sending = 0;
            end
        end

        else
        begin
            sda = 1;
            scl = 1;
            ack = 0;
        end
    end
end

endmodule