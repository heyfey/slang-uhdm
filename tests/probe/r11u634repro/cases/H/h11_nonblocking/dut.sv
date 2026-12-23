typedef struct packed { logic v; logic [2:0] tag; } cam_t;
module dut(input logic clk, input logic [1:0] w, output cam_t [1:0] c);
  always_ff @(posedge clk) c[1].tag[1:0] <= w;
endmodule
