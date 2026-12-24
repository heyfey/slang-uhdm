module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  if (f(1) == 1) begin : g
    assign o = 5;
  end
endmodule
