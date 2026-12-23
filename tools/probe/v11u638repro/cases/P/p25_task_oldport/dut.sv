typedef logic [3:0] T;
module top #(parameter int N = 2)(input logic [7:0] y, output logic o);
  task automatic t;
    input T [N-1:0] a;
    output logic b;
    b = a[0][0];
  endtask
  always_comb t(y, o);
endmodule
