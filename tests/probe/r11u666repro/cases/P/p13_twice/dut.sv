package pkg;
  parameter logic [1:0] P = {1'b1, 1'b0};
endpackage
module sub (output logic a);
  function automatic logic get_first(logic [1:0] x);
    return x[1];
  endfunction
  assign a = get_first(pkg::P);
endmodule
module top (output logic a, b);
  sub u1(.a(a));
  if (1) begin : g
    sub u2(.a(b));
  end
endmodule
