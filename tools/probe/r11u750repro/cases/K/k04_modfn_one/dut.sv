module top #(parameter int P = 3) (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] h(logic [4:0] r);
    return {3'b0, r};
  endfunction
  assign y = h(P + 1);
endmodule
