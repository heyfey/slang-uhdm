package p;
 function automatic int f(input int a, input int b = 2);
  return a - b;
 endfunction
endpackage
module sub(output logic [31:0] y);
  import p::*;
  assign y = f(1);
endmodule
module top(output logic [31:0] y);
  if (1) begin : g
    sub u(.y(y));
  end
endmodule
