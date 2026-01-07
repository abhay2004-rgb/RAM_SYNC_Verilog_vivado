module ram_2x4 (
    input clk,              // clock
    input we,               // write enable
    input addr,             // 1-bit address (2 locations)
    input [3:0] din,        // 4-bit data input
    output reg [3:0] dout   // 4-bit data output
);

    // Memory declaration: 2 locations, 4 bits each
    reg [3:0] mem [0:1];

    always @(posedge clk) begin
        if (we) begin
            mem[addr] <= din;   // write operation
        end
        dout <= mem[addr];      // read operation
    end

endmodule

