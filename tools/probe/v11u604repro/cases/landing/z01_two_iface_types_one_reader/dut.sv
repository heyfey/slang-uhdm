interface a_if #(parameter int P = 4);
  logic [7:0] d;
endinterface
interface b_if #(parameter int Q = 3);
  logic [7:0] e;
endinterface
module rd (a_if a, b_if b, output logic [7:0] o);
  logic [a.P-1:0] x;
  for (genvar i = 0; i < b.Q; i++) begin : g
    assign o[i] = a.d[i];
  end
endmodule
module top (output logic [7:0] o);
  a_if ia ();
  b_if ib ();
  rd u (.a(ia), .b(ib), .o(o));
endmodule
