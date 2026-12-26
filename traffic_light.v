// Code your design here
module traffic_light #(
    parameter CLK_PER_SEC = 10
)(
    input clk,
    input rst,
    output reg red,
    output reg yellow,
    output reg green
);

    // State encoding
    localparam RED    = 2'b00;
    localparam GREEN  = 2'b01;
    localparam YELLOW = 2'b10;

    reg [1:0] state;
    reg [31:0] count;

    // State transition and counter
    always @(posedge clk) begin
        if (rst) begin
            state <= RED;
            count <= 0;
        end
        else begin
            case (state)

                RED: begin
                    if (count == 5*CLK_PER_SEC-1) begin
                        state <= GREEN;
                        count <= 0;
                    end
                    else
                        count <= count + 1;
                end

                GREEN: begin
                    if (count == 5*CLK_PER_SEC-1) begin
                        state <= YELLOW;
                        count <= 0;
                    end
                    else
                        count <= count + 1;
                end

                YELLOW: begin
                    if (count == 2*CLK_PER_SEC-1) begin
                        state <= RED;
                        count <= 0;
                    end
                    else
                        count <= count + 1;
                end

                default: begin
                    state <= RED;
                    count <= 0;
                end

            endcase
        end
    end

    // Output logic
    always @(*) begin
        red    = 0;
        green  = 0;
        yellow = 0;

        case (state)
            RED:    red    = 1;
            GREEN:  green  = 1;
            YELLOW: yellow = 1;
            default: red   = 1;
        endcase
    end

endmodule
