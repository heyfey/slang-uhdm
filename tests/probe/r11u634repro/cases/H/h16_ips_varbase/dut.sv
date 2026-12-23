typedef struct packed { logic v; logic [2:0] tag; } cam_t;
module dut(input logic [1:0] w, input int k, output cam_t [1:0] c);
  always_comb begin
    c = '0;
    c[1].tag[k+:2] = w;
  end
endmodule
