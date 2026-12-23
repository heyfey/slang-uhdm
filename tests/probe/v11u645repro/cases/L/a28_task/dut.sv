module top(output logic [3:0] o);
  let A = 1;
  task automatic t(output logic [3:0] y);
    y = A;
  endtask
  initial t(o);
endmodule
