typedef struct packed { logic v; logic [2:0] tag; } cam_t;
module dut(input logic [1:0] w, output cam_t c [2]);
  always_comb begin
    c[0] = '0;
    c[1] = '0;
    c[1].tag[1:0] = w;
  end
endmodule
