module sub #(parameter type T = logic [3:0]) (input logic [7:0] a, input logic [7:0] b, output logic [3:0] y);
  function automatic logic [3:0] f(T [1:0] x [2]); return x[0][1] ^ x[1][0]; endfunction
  logic [7:0] arr [2];
  assign arr[0] = a; assign arr[1] = b;
  assign y = f(arr);
endmodule
module dut(input logic [7:0] a, b, output logic [3:0] y0);
  sub u0(.a(a), .b(b), .y(y0));
endmodule
