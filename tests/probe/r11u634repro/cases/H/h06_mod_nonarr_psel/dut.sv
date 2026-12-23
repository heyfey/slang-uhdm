typedef struct packed { logic v; logic [2:0] tag; } cam_t;
module dut(input logic [1:0] w, output cam_t c);
  always_comb begin
    c = '0;
    c.tag[1:0] = w;
  end
endmodule
