module sub #(parameter real G = 1.0) (input logic [7:0] a, output logic [11:0] y);
  function automatic logic [3:0] f(logic [3:0] v);
    localparam int K = int'(G * 4.0);
    return v + 4'(K);
  endfunction
  assign y = a * f(a[3:0]);
endmodule
module dut(input logic [7:0] a, output logic [11:0] y);
  sub #(.G(3.25)) u(.a(a), .y(y));
endmodule
