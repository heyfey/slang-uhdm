module dut (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    function automatic logic [7:0] f(logic [7:0] x);
      return x ^ 8'h5a;
    endfunction
    if (1) begin : h
      assign o = f(a);
    end
  end
endmodule
