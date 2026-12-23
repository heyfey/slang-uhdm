module dut (input logic [7:0] a, output logic [3:0][7:0] o);
  for (genvar i = 0; i < 4; i++) begin : g
    function automatic logic [7:0] f(logic [7:0] x, int k);
      return x + k;
    endfunction
    assign o[i] = f(a, i);
  end
endmodule
