module top;
  interface class Ma;
  endclass
  interface class Mb extends Ma;
  endclass
  class Mc implements Mb;
  endclass
endmodule
