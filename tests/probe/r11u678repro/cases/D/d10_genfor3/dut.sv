interface T;
  logic x;
endinterface
interface I (T t);
  logic [7:0] d;
endinterface
module c (I i, output logic [7:0] y);
  assign y = i.d;
endmodule
module top (output logic [7:0] y [3]);
  T tt ();
  I u (tt);
  for (genvar k = 0; k < 3; k++) begin : g
    c c0 (.i(u), .y(y[k]));
  end
endmodule
