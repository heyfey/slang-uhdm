module ch(input logic a, output logic y);
  assign y = ~a;
endmodule
module top(input logic [1:0] a, output logic [1:0] o, output logic [1:0] p, output logic [1:0] q);
  ch c [1:0] ({a[0], a[1]}, o);
  ch d [1:0] (2'b10, p);
  ch e [1:0] ('1, q);
endmodule
