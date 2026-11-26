// Project Name : Synchronous FIFO using Queue
// Description  : Testbench for verifying queue-based synchronous FIFO.

module tb;

    reg        clk;
    reg        rst;

    reg  [7:0] d_in;
    reg        wr_en;
    reg        rd_en;

    wire [7:0] d_out;

    wire       full;
    wire       empty;
    wire       half_full;
    wire       half_empty;
    wire       almost_full;
    wire       almost_empty;


    // DUT instantiation

    sync_fifo dut (
        .clk(clk),
        .rst(rst),
        .d_in(d_in),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .d_out(d_out),
        .full(full),
        .empty(empty),
        .half_full(half_full),
        .half_empty(half_empty),
        .almost_full(almost_full),
        .almost_empty(almost_empty)
    );


    // Clock generation

    initial begin

        clk = 0;

        forever #5 clk = ~clk;

    end


    // Task to display FIFO status

    task display_status;
    begin

        $display("time=%0t | count=%0d | full=%0b | empty=%0b | half_full=%0b | half_empty=%0b | almost_full=%0b | almost_empty=%0b",
                 $time,
                 dut.count,
                 full,
                 empty,
                 half_full,
                 half_empty,
                 almost_full,
                 almost_empty);

    end
    endtask


    // Task for writing data

    task write_data(input [7:0] data);
    begin

        d_in  = data;
        wr_en = 1;
        rd_en = 0;

        $display("Write data = %h", d_in);

        #10;

        display_status;

    end
    endtask


    // Task for reading data

    task read_data;
    begin

        rd_en = 1;
        wr_en = 0;

        #10;

        $display("Read data = %h", d_out);

        display_status;

    end
    endtask


    // Test sequence

    initial begin

        // Initial values
        rst   = 1;
        wr_en = 0;
        rd_en = 0;
        d_in  = 0;


        // Reset
        #10;

        rst = 0;


        // ------------------------------------------------
        // WRITE OPERATIONS
        // ------------------------------------------------

        $display("\n--- STARTING WRITE OPERATIONS ---");

        display_status;


        // Count = 1 -> Almost Empty
        write_data(8'h11);


        // Count = 2
        write_data(8'h12);


        // Count = 3
        write_data(8'h13);


        // Count = 4 -> Half Full + Half Empty
        write_data(8'h14);


        // Count = 5 -> Half Full
        write_data(8'h15);


        // Count = 6 -> Half Full
        write_data(8'h16);


        // Count = 7 -> Almost Full
        write_data(8'h17);


        // Count = 8 -> Full
        write_data(8'h18);


        wr_en = 0;


        // ------------------------------------------------
        // READ OPERATIONS
        // ------------------------------------------------

$display("\n--- STARTING READ OPERATIONS ---");


        // Count = 7 -> Almost Full
        read_data;


        // Count = 6
        read_data;


        // Count = 5
        read_data;


        // Count = 4 -> Half Full + Half Empty
        read_data;


        // Count = 3 -> Half Empty
        read_data;


        // Count = 2 -> Half Empty
        read_data;


        // Count = 1 -> Almost Empty
        read_data;


        // Count = 0 -> Empty
        read_data;


        rd_en = 0;


        // Finish simulation

        $finish;

    end

endmodule