module dut(input logic [1:0] w, output logic [7:0] o);
  typedef struct packed { logic v; logic [2:0] tag; } cam_t;
  cam_t [1:0] c;
  always_comb begin
    c = '0;
    c[1].tag[1:0] = w;
  end
  assign o = c;
endmodule
