localparam [16:0] MAP = 5;
module child();
  parameter D = MAP;
endmodule
module top();
  child #(.D(MAP)) c1();
endmodule
