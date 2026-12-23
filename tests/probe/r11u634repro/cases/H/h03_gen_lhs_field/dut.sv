typedef struct packed { logic v; logic [2:0] tag; } cam_t;
module dut(input logic [2:0] w, output cam_t [1:0] c);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      c[i] = '0;
      c[i].tag = w;
    end
  end
endmodule
