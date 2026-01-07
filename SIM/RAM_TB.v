module ram_2x4_tb;

    // Testbench signals
    reg clk;
    reg we;
    reg addr;
    reg [3:0] din;
    wire [3:0] dout;

    // Instantiate the RAM module
    ram_2x4 DUT (
        .clk(clk),
        .we(we),
        .addr(addr),
        .din(din),
        .dout(dout)
    );

    // Clock generation (10 ns period)
    always #5 clk = ~clk;

    initial begin
        // Initialize inputs
        clk  = 0;
        we   = 0;
        addr = 0;
        din  = 4'b0000;

        // Wait for global reset
        #10;

        // Write 1010 to address 0
        we   = 1;
        addr = 0;
        din  = 4'b1010;
        #10;

        // Read from address 0
        we   = 0;
        addr = 0;
        #10;

        // Write 0110 to address 1
        we   = 1;
        addr = 1;
        din  = 4'b0110;
        #10;

        // Read from address 1
        we   = 0;
        addr = 1;
        #10;

        // End simulation
        $stop;
    end

endmodule
