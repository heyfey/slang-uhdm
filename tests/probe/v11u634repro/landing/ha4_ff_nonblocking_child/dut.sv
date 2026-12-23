typedef struct packed { logic v; logic [2:0] tag; } cam_t;
module c(input logic clk, input logic [1:0] w, output cam_t [1:0] c);
  always_ff @(posedge clk) begin
    c[0].tag[1:0] <= w;
    c[1].tag[2:1] <= w;
  end
endmodule
module dut(input logic clk, input logic [1:0] w, output cam_t [1:0] c);
  c u(clk, w, c);
endmodule
