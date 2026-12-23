module top(output logic [7:0] o);
  function automatic logic [7:0] f();
    logic [1:0][3:0] v = '{default: 4'hE};
    return v;
  endfunction
  assign o = f();
endmodule
