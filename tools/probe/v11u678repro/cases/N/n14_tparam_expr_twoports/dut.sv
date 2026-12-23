interface T #(parameter W = 2 * 3, localparam L = W + 1);
  logic [L-1:0] x;
endinterface
interface I (T t);
  logic [7:0] d;
endinterface
module c (I i, I j, output logic [7:0] y);
  assign y = i.d & j.d;
endmodule
module top (output logic [7:0] y);
  T #(8) t0 ();
  T t1 ();
  I u0 (t0);
  I u1 (t1);
  c c0 (.i(u0), .j(u1), .y(y));
endmodule
