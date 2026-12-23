localparam [16:0] MAP = 5;
module child();
  parameter D = MAP;
endmodule
module top();
  child #(.D(3)) c1();
endmodule
