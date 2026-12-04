module dut(input logic [2:0] a, input logic [7:0] s, output logic [7:0] y);
  function automatic logic [7:0] f(input logic [2:0] off);
    logic [7:0] be;
    be = '0;
    be[off+:2] = 2'b11;
    return be;
  endfunction
  if (1) begin : g
    assign y = f(a);
  end
endmodule
