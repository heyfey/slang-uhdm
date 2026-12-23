interface ifc #(parameter S = 2) ();
  typedef enum logic [3:0] { C = S + 1, D } e_t;
  logic [3:0] v;
  assign v = D;
endinterface
module dut (output logic [3:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    ifc #(.S(i)) u ();
    assign o[i] = u.v;
  end
endmodule
