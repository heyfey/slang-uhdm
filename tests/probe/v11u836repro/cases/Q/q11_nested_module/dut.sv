module top(a, y);
  input a;
  output y;
  module inner(b, z);
    (* k = "v" *)
    input b;
    wire b;
    output z;
    assign z = b;
  endmodule
  inner u(.b(a), .z(y));
endmodule
