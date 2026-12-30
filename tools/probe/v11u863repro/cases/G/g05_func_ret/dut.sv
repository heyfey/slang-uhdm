module mG5 (output logic [7:0] o);
  parameter P = 3'b101;
  function automatic logic [P:0] f();
    return '0;
  endfunction
  assign o = 8'(f());
endmodule
