module class_tb ();
	interface class ihello;
		typedef int int_t;
		pure virtual function void hello(int_t val);
	endclass

	interface class ihello_ex extends ihello;
		pure virtual function void hello_ex(int_t v1, int_t v2);
	endclass
endmodule
