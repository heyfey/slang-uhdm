module top (output logic [31:0] o);
  function automatic integer f(integer v);
    return (v == 1) ? 1 : 2;
  endfunction
  if (1) begin : g
    assign o = f(1);
  end
endmodule
