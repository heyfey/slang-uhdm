// task 848 grid B: place idxpath, an escaped name as the index of a member of a hierarchical path
module sub(input logic a, output logic b);
  logic [1:0] mem;
  assign mem = {a, a};
  assign b = a;
endmodule
module top(input logic i, output logic o, output logic o2);
  localparam int \abc = 1;
  sub u (.a(i), .b(o));
  assign o2 = u.mem[\abc ];
endmodule
