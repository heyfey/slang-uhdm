module top(output logic [3:0] o);
  initial begin : blk
    let A = 1;
    o = A;
  end
endmodule
