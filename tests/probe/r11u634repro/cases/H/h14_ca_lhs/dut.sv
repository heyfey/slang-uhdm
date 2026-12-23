typedef struct packed { logic v; logic [2:0] tag; } cam_t;
module dut(input logic [1:0] w, output cam_t [1:0] c);
  assign c[1].tag[1:0] = w;
  assign c[1].tag[2] = 1'b0;
  assign c[1].v = 1'b0;
  assign c[0] = '0;
endmodule
