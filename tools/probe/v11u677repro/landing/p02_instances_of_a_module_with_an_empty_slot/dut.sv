module child(a, , b);
  input a;
  output b;
  assign b = a;
endmodule
module mid(input i, output o);
  child u(i, , o);
endmodule
module top(input i, input j, output o0, output o1, output o2, output [1:0] o3, output [1:0] o4, output o5, output o6);
  child u0(i & j, , o0);
  child u1(.a(i), .b(o1));
  child u2(i);
  child u3 [1:0] ({i, j}, , o3);
  for (genvar k = 0; k < 2; k++) begin : g
    child u(i, , o4[k]);
  end
  mid m0(i, o5);
  mid m1(j, o6);
endmodule
