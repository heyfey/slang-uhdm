typedef struct packed { logic v; logic [2:0] tag; } cam_t;
module dut #(parameter H = 1) (input logic [1:0] w, output cam_t [1:0] c);
  always_comb begin
    c = '0;
    c[1].tag[H:0] = w;
  end
endmodule
