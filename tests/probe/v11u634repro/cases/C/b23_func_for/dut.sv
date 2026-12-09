module top #(parameter int EN = 1)(input logic [3:0] sv, output logic [7:0] q);
  if (EN) begin : g
    function automatic logic [7:0] f(input logic [3:0] a);
      logic [7:0] r;
      r = '0;
      for (int k = 0; k < 2; k++) r = r + 8'(a);
      return r;
    endfunction
    always_comb q = f(sv);
  end
endmodule
