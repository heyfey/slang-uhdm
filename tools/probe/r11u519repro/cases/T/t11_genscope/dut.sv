module dut(input logic [7:0] a, output logic [7:0] y);
  function automatic int f(input int x);
    return x * 2;
  endfunction
  if (1) begin : g
    localparam int P = f(3);
    assign y = P + a;
  end
endmodule
