typedef struct packed { logic [1:0] a; logic b; } s3_t;
module child(input s3_t [1:0] i [2], output logic [5:0] o);
  assign o = i[0] ^ i[1];
endmodule
module top(input logic [2:0] d, output logic [5:0] o);
  s3_t [1:0] w [2];
  assign w[0] = {d, d};
  assign w[1] = {~d, d};
  child u(.i(w), .o(o));
endmodule
