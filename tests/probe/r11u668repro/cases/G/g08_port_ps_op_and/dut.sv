module sub (input logic a, output logic y);
  assign y = a;
endmodule
module top (input logic w, input logic [1:0] s, output logic [3:0] y);
  for (genvar i = 0; i < 4; i++) begin : g
    sub u (.a(w && (s == i[1:0])), .y(y[i]));
  end
endmodule
