package com.moran.reader;

import android.content.Context;
import java.util.List;

/** Compile-time stub; the real Store object is in classes.dex. */
public final class Store {
    public static final Store INSTANCE = new Store();

    public List<Book> loadBooks(Context ctx) { return null; }
    public void saveBooks(Context ctx, List<Book> books) { }
    public List<Folder> loadFolders(Context ctx) { return null; }
    public void saveFolders(Context ctx, List<Folder> folders) { }
    public List<Favorite> loadFavorites(Context ctx) { return null; }
    public void saveFavorites(Context ctx, List<Favorite> favorites) { }
    public List<Rule> loadRules(Context ctx) { return null; }
    public void saveRules(Context ctx, List<Rule> rules) { }
    public List<Bookmark> loadBookmarks(Context ctx) { return null; }
    public void saveBookmarks(Context ctx, List<Bookmark> bookmarks) { }
    public void updateBook(Context ctx, String id, int chapter, float progress) { }
    public String hashPass(String s) { return null; }
}
