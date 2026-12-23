package p;
 function automatic int f(input int a, input int b = 2);
  return a - b;
 endfunction
endpackage
module sub(output logic [31:0] y);
  assign y = p::f(4);
endmodule
module top(output logic [31:0] y, z);
  sub u1(.y(y));
  sub u2(.y(z));
endmodule
