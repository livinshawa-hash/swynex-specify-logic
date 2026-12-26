// Synchronous active-high reset, rising-edge clock, registered output
module controller (
  input  wire clk, reset, enable, input_a, input_b,
  output reg  y
);
  always @(posedge clk) begin
    if (reset) y <= 1'b0;
    else       y <= enable & input_a & input_b;
  end
endmodule
