
build:
	npm rebuild

run-develop:
	npm run dev

clean:
	find node_modules -name .gitignore -exec rm -v {} \;
