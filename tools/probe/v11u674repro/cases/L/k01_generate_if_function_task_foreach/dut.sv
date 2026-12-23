package tp;
  parameter logic [15:0][3:0] TBL = {4'h2,4'h1,4'h7,4'h4,4'h8,4'hF,4'hE,4'h3,4'hD,4'hA,4'h0,4'h9,4'hB,4'h6,4'h5,4'hC};
  parameter logic [3:0][3:0][3:0] M = 64'h0123456789ABCDEF;
endpackage
module top #(parameter int K = 1) (input logic [3:0] a, output logic [3:0] y, output logic [3:0] z, output logic [3:0] w);
  if (K == 1) begin : g
    function automatic logic [3:0] f(input logic [3:0] i);
      logic [3:0] l;
      l = i;
      return tp::TBL[l] ^ tp::TBL[i];
    endfunction
    task automatic t(input logic [3:0] i, output logic [3:0] o);
      o = tp::TBL[i];
    endtask
    logic [3:0] arr [2];
    always_comb begin
      y = f(a);
      t(a, z);
      w = 0;
      foreach (arr[k]) w = w ^ tp::TBL[k];
    end
  end
endmodule
