`timescale 1ns/1ps

module traffic_light_tb;

    reg clk;
    reg rst;

    wire red;
    wire yellow;
    wire green;

    // Instantiate the design
    traffic_light #(
        .CLK_PER_SEC(10)
    ) uut (
        .clk(clk),
        .rst(rst),
        .red(red),
        .yellow(yellow),
        .green(green)
    );

    // Clock generation: 10 Hz
    initial clk = 0;

    always #50000000 clk = ~clk;

    // Reset and simulation
    initial begin
        rst = 1;

        #200000000;
        rst = 0;

        #25000000000;

        $finish;
    end

    // Generate waveform
    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, traffic_light_tb);
    end

endmodule
