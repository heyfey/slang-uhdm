// landing 890 z02: delays of continuous assignments and net declarations in several written forms
module dut #(parameter D1 = 3, parameter real DR = 1.5) (input a, input b, output o0, output o1, output o2, output o3,
                                                       output o4, output o5, output o6, output o7);
  localparam D2 = D1 + 1;
  specparam  SP = 2;
  assign #5 o0 = a;
  assign #(5) o1 = a;
  assign #D1 o2 = a & b;
  assign #(D1) o3 = a | b;
  assign #(D1 + 1) o4 = a ^ b;
  assign #(D1, D2) o5 = ~a;
  assign #(1:2:3) o6 = ~b;
  assign #(DR) o7 = a;
  wire #3 w0 = a;
  wire #(D2) w1 = b;
  wire #(SP) w2 = a;
endmodule
