module dut(input logic a, output logic [63:0] o);
  typedef enum logic [3:0] {E0, E1, E2} e_t;
  generate if (1) begin : g
    e_t lv;
    assign lv = 1'b1 ? E1 : E0;
    assign o = lv;
  end endgenerate
endmodule
