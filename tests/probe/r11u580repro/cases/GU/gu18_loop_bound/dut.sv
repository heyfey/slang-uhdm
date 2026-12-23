// § genIfUnitParamBindTop580 neighbour — a module-level LOOP generate's bound binds (already right)
parameter int unsigned P = 2;
module top(output logic [3:0] o);
  for (genvar i = 0; i < P; i++) begin : g
    assign o[i] = 1'b0;
  end
  assign o[3:2] = '0;
endmodule
