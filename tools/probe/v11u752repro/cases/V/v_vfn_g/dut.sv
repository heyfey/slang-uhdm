package pk;
  function automatic logic [7:0] f(input int x); return x + 1; endfunction
  parameter logic [7:0] P = f(2);
endpackage
module top #(parameter bit H = 1'b0)(output logic [7:0] o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule
