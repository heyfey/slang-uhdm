package pk;
  typedef logic [3:0][39:0] perm_t;
  typedef logic [127:0] key_t;
  typedef logic signed [95:0] skey_t;
  parameter perm_t PermDefault = {40'h1, 40'h2, 40'h3, 40'h4};
  parameter key_t KeyDefault = 128'h0123_4567_89ab_cdef_0123_4567_89ab_cdef;
  parameter skey_t SKeyDefault = {32'h1, 32'h2, 32'h3};
endpackage
module leaf import pk::*; #(
  parameter perm_t Perm = PermDefault,
  parameter key_t Key = KeyDefault,
  parameter skey_t SKey = SKeyDefault
) (output logic o);
  assign o = ^Perm ^ (^Key) ^ (^SKey);
endmodule
module wrap import pk::*; #(
  parameter perm_t Perm = PermDefault,
  parameter key_t Key = KeyDefault,
  parameter skey_t SKey = SKeyDefault
) (output logic o);
  leaf #(.Perm(Perm), .Key(Key), .SKey(SKey)) u_leaf (.o(o));
endmodule
module top(output logic a, output logic b);
  import pk::*;
  wrap u0 (.o(a));
  wrap #(.Perm({40'h5, 40'h6, 40'h7, 40'h8}), .Key(128'hff)) u1 (.o(b));
endmodule
