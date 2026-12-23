typedef struct packed { logic v; logic [2:0] tag; } cam_t;
module c(input logic [1:0] w, output cam_t [1:0] c);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      c[i] = '0;
      c[i].tag[1:0] = w;
    end
  end
endmodule
module dut(input logic [1:0] w, output cam_t [1:0] c0, c1);
  c u0(w, c0);
  c u1(w, c1);
endmodule
